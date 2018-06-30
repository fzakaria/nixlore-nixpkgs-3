From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Placeholder for sha256s to avoid length check
Date: Sat, 30 Jun 2018 10:15:20 +0000
Message-ID: <42736.c401531730@nixpkgs.nixlore.dev>
In-Reply-To: <42736@nixpkgs.nixlore.dev>
References: <42736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42736#issuecomment-401531730
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative is that in the case of a missing hash attribute, the correct hash is reported in a user friendly manner.
