From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [HaskellNG] Go back to forcing locale
Date: Fri, 23 Jan 2015 07:19:37 +0000
Message-ID: <5904.c71156279@nixpkgs.nixlore.dev>
In-Reply-To: <5904@nixpkgs.nixlore.dev>
References: <5904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5904#issuecomment-71156279
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you are right! We set the env variables in the build process, but not in the interactive shell. Thanks!
