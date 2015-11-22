From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bcrypt for hashedPassword(?)
Date: Sun, 22 Nov 2015 05:01:25 +0000
Message-ID: <11201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11201
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `users.users.<name?>.hashedPassword` use _sha-512_. Is it secure enough? Probably better to use more secure hash like `bcrypt`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11201
