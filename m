From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx reloading is bad UX
Date: Fri, 15 Nov 2019 12:31:04 +0000
Message-ID: <73455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73455
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, if you set `services.nginx.enableReload = true` and deploy an error in nginx configuration, there won't be any feedback to the user that reloading failed (unless you look at the logs).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73455
