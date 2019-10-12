From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tflint: 0.12.0 -> 0.12.1
Date: Sat, 12 Oct 2019 21:10:18 +0000
Message-ID: <71035.c541361701@nixpkgs.nixlore.dev>
In-Reply-To: <71035@nixpkgs.nixlore.dev>
References: <71035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71035#issuecomment-541361701
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 thanks for testing it, somehow buildGoModule 
 is generating a different hash with Go 1.13 https://github.com/NixOS/nixpkgs/pull/71049
