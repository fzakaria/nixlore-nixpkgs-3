From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-vdagent module: start in foreground so logs are visible
Date: Sun, 03 Sep 2017 13:36:06 +0000
Message-ID: <28921.c326805394@nixpkgs.nixlore.dev>
In-Reply-To: <28921@nixpkgs.nixlore.dev>
References: <28921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28921#issuecomment-326805394
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know whether spice-vdagent currently signals readiness by forking? Are there any services starting (immediately) after it? Just wondering if this will introduce any races.
