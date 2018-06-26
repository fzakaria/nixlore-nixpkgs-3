From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generated/options-db.xml parse error
Date: Tue, 26 Jun 2018 20:57:22 +0000
Message-ID: <42578.c400459697@nixpkgs.nixlore.dev>
In-Reply-To: <42578@nixpkgs.nixlore.dev>
References: <42578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42578#issuecomment-400459697
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Chiiruno If it occurs again, I ended up working around it temporarily by setting `services.nixosManual.enable = false;`
