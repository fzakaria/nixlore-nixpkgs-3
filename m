From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox no WebGL on Intel hardware: FEATURE_FAILURE_GLXTEST_FAILED
Date: Mon, 03 May 2021 00:28:58 +0000
Message-ID: <81514.c830969567@nixpkgs.nixlore.dev>
In-Reply-To: <81514@nixpkgs.nixlore.dev>
References: <81514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81514#issuecomment-830969567
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Arch Linux, AMD iGPU with mesa drivers installed on Arch and running with or without nixGL wrapper. With `firefox-wayland` package I get this:
```
JavaScript warning: https://get.webgl.org/, line 193: WebGL warning: <Create>: WebglAllowWindowsNativeGl:false restricts context creation on this system.
JavaScript warning: https://get.webgl.org/, line 193: Failed to create WebGL context: WebGL creation failed:
* WebglAllowWindowsNativeGl:false restricts context creation on this system.
* Exhausted GL driver options.
```
