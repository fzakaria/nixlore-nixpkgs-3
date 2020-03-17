From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: restore OpenCL support.
Date: Tue, 17 Mar 2020 19:47:49 +0000
Message-ID: <82729.c600264259@nixpkgs.nixlore.dev>
In-Reply-To: <82729@nixpkgs.nixlore.dev>
References: <82729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82729#issuecomment-600264259
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, that's too bad! This is what clinfo tell me now, but I don't really have a clue what everything means.

That looks good. In case the driver is not found you would simply get:

    ERROR: clGetPlatformIDs(-1001)
