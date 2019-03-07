From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Thu, 07 Mar 2019 19:38:24 +0000
Message-ID: <57027.c470664670@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-470664670
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing test in question for `gtksourceview*` is 
```
FAIL: test-language
===================

/Language/language-properties: **
GtkSourceView:ERROR:test-language.c:92:compare_strv: assertion failed (strv[i] == expected_strv[i]): ("test-full:string" == "test-full:keyword")
FAIL test-language (exit status: 134)
```
