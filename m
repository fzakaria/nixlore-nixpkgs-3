From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/NixOS jobset bloat
Date: Sat, 16 Jan 2016 20:42:38 +0000
Message-ID: <12203.c172256671@nixpkgs.nixlore.dev>
In-Reply-To: <12203@nixpkgs.nixlore.dev>
References: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-172256671
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Here](https://github.com/NixOS/nixpkgs/pull/12410#issuecomment-172240316) are my numbers for anyone interested. This is just one sample; I doubt it's the last word on evaluation performance, but there is clear evidence Hydra would benefit from evaluating expressions from RAM.
