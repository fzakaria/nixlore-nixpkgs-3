From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: all installer tests are broken
Date: Fri, 31 Aug 2018 13:43:11 +0000
Message-ID: <45866.c417668295@nixpkgs.nixlore.dev>
In-Reply-To: <45866@nixpkgs.nixlore.dev>
References: <45866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45866#issuecomment-417668295
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are designed to run in a sandbox and shouldn't use the network at all.
