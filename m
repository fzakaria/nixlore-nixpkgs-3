From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installer iso does not boot with AMD Ryzen 7 with Vega 10 integrated graphics
Date: Sat, 26 Jan 2019 19:57:40 +0000
Message-ID: <54378.c457861089@nixpkgs.nixlore.dev>
In-Reply-To: <54378@nixpkgs.nixlore.dev>
References: <54378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54378#issuecomment-457861089
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it freezes every time X starts. It freezes with either `DRM_AMD_DC_DCN1_01 y` set or `DRM_AMD_DC_DCN1_0 y` set.

The X log ends with:

```
(II) Initializing extension DRI2
(II) AMDGPU(0): Setting screen physical size to 508 x 285
```
