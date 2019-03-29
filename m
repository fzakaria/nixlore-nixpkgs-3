From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql: Move socket dir to /run/postgresql
Date: Fri, 29 Mar 2019 21:39:20 +0000
Message-ID: <57677.c478158076@nixpkgs.nixlore.dev>
In-Reply-To: <57677@nixpkgs.nixlore.dev>
References: <57677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57677#issuecomment-478158076
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a discussion topic here https://www.postgresql.org/message-id/CANZg%2Byd2OdqxM%3DHwnrkT-QecNMqLKNp%2BbGO_2SirJGznGK6h_w%40mail.gmail.com

Meanwhile, we just have to mention in release notes that `pg_ctl` should use custom socket dir (XDG_RUNTIME_DIR for users, /tmp for nix build environment) both for client and server.
