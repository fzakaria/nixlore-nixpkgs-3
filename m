From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser WebEngine backend has SSL errors on Google domains
Date: Thu, 23 Mar 2017 11:53:03 +0000
Message-ID: <23987.c288695297@nixpkgs.nixlore.dev>
In-Reply-To: <23987@nixpkgs.nixlore.dev>
References: <23987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23987#issuecomment-288695297
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I just tried accessing google.com and get ERR_INSECURE_RESPONSE on 17.03 with `./result/bin/qutebrowser --backend webengine`
