From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 80.0.3987.149 -> 80.0.3987.162
Date: Thu, 02 Apr 2020 13:45:57 +0000
Message-ID: <83956.c607856647@nixpkgs.nixlore.dev>
In-Reply-To: <83956@nixpkgs.nixlore.dev>
References: <83956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83956#issuecomment-607856647
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few delayed updates for completeness:
- `chromiumDev` did unfortunately break again (version 82 was working on x86_64) - I already pushed 36c712370912b808b52879a40dbb0d62e88cef23 but I'll probably wait for #83618 with the second fix to avoid unnecessary complications
- Backport for 20.03: https://github.com/NixOS/nixpkgs/commit/bb34ef369ef20d27c6472865ae40f62ea8c7a174
