From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_12: init at go 1.12
Date: Sun, 03 Mar 2019 09:36:32 +0000
Message-ID: <56500.c469005272@nixpkgs.nixlore.dev>
In-Reply-To: <56500@nixpkgs.nixlore.dev>
References: <56500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56500#issuecomment-469005272
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The checksum error on darwin should be fixed though:

@GrahamcOfBorg build go_1_12

I suspect it might be a related to case-insenstive filesystem again.
