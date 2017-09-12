From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spin: 6.4.6 -> 6.4.7
Date: Tue, 12 Sep 2017 22:51:25 +0000
Message-ID: <29262.c329006346@nixpkgs.nixlore.dev>
In-Reply-To: <29262@nixpkgs.nixlore.dev>
References: <29262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29262#issuecomment-329006346
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HTTP response headers of e.g. http://spinroot.com/spin/Src/ contain `Server: cloudflare-nginx` and `Cf-Ray: 39d665b9543542b5-OSL`, so it is served by CloudFlare. Certainly they do not block curl because it's curl, but they occasionally replace real content with a captcha page (especially when requesting IP address is associated with automatic high volume activity), and this blocks curl.
