From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rox-filer: init at 2.11
Date: Mon, 15 Aug 2016 22:27:08 +0000
Message-ID: <17650.c239948412@nixpkgs.nixlore.dev>
In-Reply-To: <17650@nixpkgs.nixlore.dev>
References: <17650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17650#issuecomment-239948412
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More importantly, I think you might need to add `docbook_xsl` or something for this to work in a sandboxed build environment (on my end it fails trying to retrieve some missing xml stuff over the network).
