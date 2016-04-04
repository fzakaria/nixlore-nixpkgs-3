From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Mon, 04 Apr 2016 02:53:10 +0000
Message-ID: <14417.c205110146@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-205110146
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I added a commit to remove the patches of the following variables:
- `GTK_DEBUG`
- `GTK_OVERLAY_SCROLLING`
- `GTK_CSS_DEBUG`
- `GTK_STYLE_CONTEXT_WARNING`
- `GTK_TEST_TOUCHSCREEN`
- `GTK_INSPECTOR_DISPLAY`
- `GTK_WIDGET_ASSERT_COMPONENTS`
- `GTK_CSD`

So now, the only patched variables are:
- `GTK_IM_MODULE_FILE`
- `GTK_THEME`
- `GTK_DATA_PREFIX`
- `GTK_PATH`
- `GTK_IM_MODULE`
- `GTK_EXE_PREFIX`
