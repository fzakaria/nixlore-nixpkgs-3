From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.ldap: remove
Date: Wed, 06 May 2020 12:58:52 +0000
Message-ID: <87004.c624633615@nixpkgs.nixlore.dev>
In-Reply-To: <87004@nixpkgs.nixlore.dev>
References: <87004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87004#issuecomment-624633615
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I pushed a new commit that only removes the broken VM tests, and adds you as a maintainer to the `openldap` module. The `openldap.nix` vm test is left as it is (and was all the time)
