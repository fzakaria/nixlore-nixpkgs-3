From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: browserpass does not taltk to firefox 57
Date: Mon, 16 Apr 2018 08:19:59 +0000
Message-ID: <33748.c381518374@nixpkgs.nixlore.dev>
In-Reply-To: <33748@nixpkgs.nixlore.dev>
References: <33748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33748#issuecomment-381518374
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sender.tab is undefined  main.js:614
	onConnect moz-extension://4e45aadd-f0f9-4cdc-9570-a879260fd7e6/background_scripts/main.js:614:15
	onConnect self-hosted:994:17
	<anonymous> moz-extension://4e45aadd-f0f9-4cdc-9570-a879260fd7e6/background_scripts/main.js:110:41
	apply self-hosted:4290:5
	applySafeWithoutClone resource://gre/modules/ExtensionCommon.jsm:301:16
	addListener/asyncWithoutClone/< resource://gre/modules/ExtensionCommon.jsm:1776:20
Error: WebExtension context not found! ExtensionParent.jsm:855:13
OpenGL compositor Initialized Succesfully.
Version: 3.0 Mesa 17.3.6
Vendor: Intel Open Source Technology Center
Renderer: Mesa DRI Intel(R) HD Graphics 5500 (Broadwell GT2) 
FBO Texture Target: TEXTURE_2D
stderr output from native app com.dannyvankooten.browserpass: [Browserpass] 2018/04/16 10:15:47 Unable to detect the location of gpg binary

An unexpected error occurred  background.js:64:11
	onMessage/< moz-extension://ca367b4a-7dde-4fb8-bf09-6c654a466ace/background.js:64:11
login is undefined  background.js:33
	fillLoginForm moz-extension://ca367b4a-7dde-4fb8-bf09-6c654a466ace/background.js:33:1
	onMessage/</< moz-extension://ca367b4a-7dde-4fb8-bf09-6c654a466ace/background.js:73:13
	apply self-hosted:4290:5
	applySafeWithoutClone resource://gre/modules/ExtensionCommon.jsm:301:16
	wrapPromise/< resource://gre/modules/ExtensionCommon.jsm:470:13
Unchecked lastError value: Error: Script 'moz-extension://ca367b4a-7dde-4fb8-bf09-6c654a466ace/inject.js' result is non-structured-clonable data  ExtensionCommon.jsm:425
	withLastError resource://gre/modules/ExtensionCommon.jsm:425:9
	wrapPromise/< resource://gre/modules/ExtensionCommon.jsm:478:11
Unchecked lastError value: Error: login is undefined  ExtensionCommon.jsm:425
	withLastError resource://gre/modules/ExtensionCommon.jsm:425:9
	wrapPromise/< resource://gre/modules/ExtensionCommon.jsm:478:11
```
Thats the output.
`stderr output from native app com.dannyvankooten.browserpass: [Browserpass] 2018/04/16 10:15:47 Unable to detect the location of gpg binary` looks interesting. How does that happen?
