From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapGAppsHook without GST (or GRL): makeWrapper doesn't understand the arg GI_TYPELIB_PATH
Date: Wed, 11 Dec 2019 14:26:09 +0000
Message-ID: <75443.c564567028@nixpkgs.nixlore.dev>
In-Reply-To: <75443@nixpkgs.nixlore.dev>
References: <75443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75443#issuecomment-564567028
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks both! The suggested preFixup makeWrapperArgs works for me. Closing as there is both a fix to the docs and one for wrap-gapps-hook-shell which has been committed.
