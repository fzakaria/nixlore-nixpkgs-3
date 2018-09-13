From: "sterfield" <sterfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sickbeard/Sickgear/Sickrage: Init and module
Date: Thu, 13 Sep 2018 17:59:19 +0000
Message-ID: <46607.c421097203@nixpkgs.nixlore.dev>
In-Reply-To: <46607@nixpkgs.nixlore.dev>
References: <46607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46607#issuecomment-421097203
X-GitHub-Login: sterfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sterfield Interesting. Does sickbeard not store download files under the directory specified? How would that work with DynamicUser?

As far as I can remember, no. Sickbeard is storing its db in the `data` path, but download folders are then added after by the user.
