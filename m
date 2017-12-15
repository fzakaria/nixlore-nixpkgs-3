From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-update-activation-environment is broken
Date: Fri, 15 Dec 2017 19:54:18 +0000
Message-ID: <17943.c352096924@nixpkgs.nixlore.dev>
In-Reply-To: <17943@nixpkgs.nixlore.dev>
References: <17943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17943#issuecomment-352096924
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My conclusions from this little adventure is that the current default dbus setup causes pretty severe loss in functionality. To fix this NixOS should move to dbus socket activation by default (or even completely remove non-socket activated session dbus).

What are the remaining obstacles to making dbus socket activation the default?
