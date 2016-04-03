From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Sun, 03 Apr 2016 12:04:43 +0000
Message-ID: <14417.c204951551@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-204951551
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Result of a quick `grep` in gtk3 source:
- `GTK_THEME`
- `GTK_DEBUG`
- `GTK_OVERLAY_SCROLLING`
- `GTK_CSS_DEBUG`
- `GTK_DATA_PREFIX`
- `GTK_EXE_PREFIX`
- `GTK_PATH`
- `GTK_STYLE_CONTEXT_WARNING`
- `GTK_IM_MODULE`
- `GTK_MODULES`
- `GTK_TEST_TOUCHSCREEN`
- `GTK_INSPECTOR_DISPLAY`
- `GTK_WIDGET_ASSERT_COMPONENTS`
- `GTK_CSD`

Is it fine to patch all these?
