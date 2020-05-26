From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin.{go-dbus-generator;dbus-factory}: remove
Date: Tue, 26 May 2020 17:28:07 +0000
Message-ID: <88954.r418520521@nixpkgs.nixlore.dev>
In-Reply-To: <88954@nixpkgs.nixlore.dev>
References: <88954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88954#pullrequestreview-418520521
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

My only suggestion was that something else depended on `dbus-factory` (still visible above, at least for me), which was breaking evaluation. Since that's getting removed, looks good now!

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
