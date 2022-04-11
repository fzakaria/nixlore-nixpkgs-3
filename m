From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wordpress: no option to add languages
Date: Mon, 11 Apr 2022 12:46:12 +0000
Message-ID: <75598.c1095006478@nixpkgs.nixlore.dev>
In-Reply-To: <75598@nixpkgs.nixlore.dev>
References: <75598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75598#issuecomment-1095006478
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Language packs would need to be update in parallel with wordpress itself, so to support languages declaratively we'd need an update script. Fortunately wordpress offers an API where it advertises all supported languages and download locations: https://api.wordpress.org/translations/core/1.0/

(Mentioning this here, because it came up in #de:nixos.org and I found the API endpoint, which looked quite useful. I have no personal interest in WP.)
