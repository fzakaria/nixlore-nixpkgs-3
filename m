From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: restore OpenCL support.
Date: Sun, 17 May 2020 10:40:06 +0000
Message-ID: <82729.r413149059@nixpkgs.nixlore.dev>
In-Reply-To: <82729@nixpkgs.nixlore.dev>
References: <82729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82729#pullrequestreview-413149059
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The change looks good but openCL support should be optional to avoid a large closure size increase.
For convenience, a `mesa-opencl` package could be added so that users don't have to rebuild mesa.
