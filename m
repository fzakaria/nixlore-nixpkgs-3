From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Rudimentary documentation for Subversion-inside-Apache HTTP.
Date: Tue, 10 Nov 2020 22:31:24 +0000
Message-ID: <78168.c725007028@nixpkgs.nixlore.dev>
In-Reply-To: <78168@nixpkgs.nixlore.dev>
References: <78168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78168#issuecomment-725007028
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mikesperber the `EditorConfig` check is failing due to trailing whitespace in `subversion.xml`. Aside from that I think this looks good :+1: 

@Ma27 do you mind taking one more quick look, reading this over and making sure it works for you? The knowledge is a bit `httpd` specific, but just fake your way through that if you need to and make sure you're happy :smile:
