From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfpc: Fix gstreamer video playback issue #73321
Date: Mon, 20 Jan 2020 19:26:31 +0000
Message-ID: <78125.c576403193@nixpkgs.nixlore.dev>
In-Reply-To: <78125@nixpkgs.nixlore.dev>
References: <78125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78125#issuecomment-576403193
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird that it didn't bail out https://github.com/pdfpc/pdfpc/blob/66bbd9c1c9626ac23fe9b391775e2680b05af332/src/CMakeLists.txt#L17
