From: "aeph6Ee0" <aeph6Ee0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Declarative_systemd-nspawn_container_service_(Debian)_fails?= =?utf-8?q?_to_build_with_error:_attribute_=E2=80=98instances=E2=80=99_mis?= =?utf-8?q?sing?=
Date: Sat, 22 Apr 2017 21:55:29 +0000
Message-ID: <25097.c296404143@nixpkgs.nixlore.dev>
In-Reply-To: <25097@nixpkgs.nixlore.dev>
References: <25097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25097#issuecomment-296404143
X-GitHub-Login: aeph6Ee0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if someone qualified (e.g. @ericsagnes @groxxda) could review (and hopefully merge) the patch above.

@danbst:  `systemd.nspawn.<name>.enable = true;` does not have the desired effect, but I think this should be covered in a seperate issue.
