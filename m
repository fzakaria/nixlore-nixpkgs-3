From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simp_le: Bump to b9d95e862536d1242e1ca6d7dac5691f32f11373
Date: Thu, 25 Feb 2016 16:30:16 +0000
Message-ID: <13451.c188864330@nixpkgs.nixlore.dev>
In-Reply-To: <13451@nixpkgs.nixlore.dev>
References: <13451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13451#issuecomment-188864330
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: We should definitely support changing SANs for existing certs.

One thing I don't like about this is that a new private key will be generated, but I guess there is no way around that with simp_le. I wonder how much time the simp_le devs will need to release a new version so this hack wouldn't be necessary.

cc @abbradar
