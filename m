From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-cli: enable dbus functionality
Date: Tue, 05 Nov 2019 14:21:16 +0000
Message-ID: <72829.r311765958@nixpkgs.nixlore.dev>
In-Reply-To: <72829@nixpkgs.nixlore.dev>
References: <72829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72829#pullrequestreview-311765958
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually, I just noticed that `dbus_java` and `libmatthew_java` are Linux-only, it would be good to keep this working on darwin in the spirit of not breaking things that worked previously.
