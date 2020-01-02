From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apr: fix static musl build
Date: Thu, 02 Jan 2020 17:35:55 +0000
Message-ID: <76827.c570281073@nixpkgs.nixlore.dev>
In-Reply-To: <76827@nixpkgs.nixlore.dev>
References: <76827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76827#issuecomment-570281073
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should maybe use `stdenv.hostPlatform.isMusl` for now.
