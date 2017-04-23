From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: Fix the xsession parameters
Date: Sun, 23 Apr 2017 10:51:34 +0000
Message-ID: <25138.c296434750@nixpkgs.nixlore.dev>
In-Reply-To: <25138@nixpkgs.nixlore.dev>
References: <25138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25138#issuecomment-296434750
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not fix the problem with sddm. I actually find the current `display-manager` script too complex and would actually prefer to have a script per desktop file instead of relying on shell scripts parsing.
