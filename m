From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure dbus detects new services
Date: Wed, 01 Feb 2017 11:26:17 +0000
Message-ID: <20871.c276634521@nixpkgs.nixlore.dev>
In-Reply-To: <20871@nixpkgs.nixlore.dev>
References: <20871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20871#issuecomment-276634521
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar, @cstrahan I explained above why /etc is not a good default choice. Now, I have overlooked the importance of session instances in this issue. If session dbus instances can be started by anyone, then /etc becomes the right place to use.
Now, I am still unable to understand why it worked before. I will investigate and report in #22302
