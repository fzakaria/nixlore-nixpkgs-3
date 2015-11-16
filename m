From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipelight: Add support for 32 bit linux via #9000
Date: Mon, 16 Nov 2015 16:43:32 +0000
Message-ID: <11060.c157092909@nixpkgs.nixlore.dev>
In-Reply-To: <11060@nixpkgs.nixlore.dev>
References: <11060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11060#issuecomment-157092909
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cillianderoiste: Hi again. I'm not sure it can help, but here are the notes I took for myself that
allowed use of pipelight on my side:
-  Install the "User Agent Overrider" firefox extension.
-  From a user shell: `pipelight-plugin --enable silverlight5.1`.
-  So that the plugin is recognized, you need to flush the firefox
  plugin cache.
-  Type `about:support` in the browser url bar.
-  Open the _profile directory_ by clicking on the _Open Directory_
  button.
-  Close the browser.
-  Manually delete the `pluginreg.dat` file you will find there.
-  Restart the browser.
-  When the time comes to use Silverlight (e.g.: watching a netflix movie),
  select the `Windows / Firefox 29` agent.
