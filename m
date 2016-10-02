From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: build embedded, uwsgi: enable php plugin
Date: Sun, 02 Oct 2016 17:00:46 +0000
Message-ID: <19139.c250981856@nixpkgs.nixlore.dev>
In-Reply-To: <19139@nixpkgs.nixlore.dev>
References: <19139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19139#issuecomment-250981856
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar: My changes are not responsible for the failure, the same error already occurred in #18860. `uwsgi php70 php56 php70-embed` build fine on Linux and NixOS with sandboxing.
