From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pure setuid-wrappers in nix store
Date: Fri, 04 Dec 2015 10:18:45 +0000
Message-ID: <11435.c161929985@nixpkgs.nixlore.dev>
In-Reply-To: <11435@nixpkgs.nixlore.dev>
References: <11435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11435#issuecomment-161929985
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I see a chicken-and-egg issue -- if a user (not root) runs that wrapper it needs to be setuid itself to make the copied binary setuid.
