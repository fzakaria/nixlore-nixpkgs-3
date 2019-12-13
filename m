From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wordpress: no option to add languages
Date: Fri, 13 Dec 2019 11:54:52 +0000
Message-ID: <75598.c565415197@nixpkgs.nixlore.dev>
In-Reply-To: <75598@nixpkgs.nixlore.dev>
References: <75598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75598#issuecomment-565415197
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `wordpress 4` has the user define this in the web interface: https://wordpress.org/support/article/editing-wp-config-php/#language-and-language-directory

For any version below that `extraConfig` could be used: https://wordpress.org/support/article/editing-wp-config-php/#wordpress-v3-9-6-and-below
