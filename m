From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use builtins.unsafeGetAttrPos or similar to provide better module system locations
Date: Sun, 24 Jun 2018 00:22:13 +0000
Message-ID: <15417.c399719395@nixpkgs.nixlore.dev>
In-Reply-To: <15417@nixpkgs.nixlore.dev>
References: <15417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15417#issuecomment-399719395
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I remember when going through the module system implementation, `unsafeGetAttrPos` is used in a few places now?
