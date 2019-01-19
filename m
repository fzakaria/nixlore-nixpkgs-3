From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 2.3.2 -> 2.4.0
Date: Sat, 19 Jan 2019 14:45:40 +0000
Message-ID: <52888.c455786371@nixpkgs.nixlore.dev>
In-Reply-To: <52888@nixpkgs.nixlore.dev>
References: <52888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52888#issuecomment-455786371
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GDAL was broken since the poppler 0.73 upgrade.  I pushed this update as well as patches for poppler issue to master: https://github.com/NixOS/nixpkgs/commit/6f8e0ae6087c4062dea5ea9ba055264be08dd869 https://github.com/NixOS/nixpkgs/commit/d2f39adea91aa8d682a7c3b06a08ff0050781d21

See also https://github.com/OSGeo/gdal/issues/1208
