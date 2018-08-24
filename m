From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: Use system ffmpeg on aarch64
Date: Fri, 24 Aug 2018 11:40:13 +0000
Message-ID: <45122.c415734194@nixpkgs.nixlore.dev>
In-Reply-To: <45122@nixpkgs.nixlore.dev>
References: <45122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45122#issuecomment-415734194
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed mistake: Replaced `isArm`, as it is a synonym for `isAarch32` and so doesn't cover `isAarch64`.
