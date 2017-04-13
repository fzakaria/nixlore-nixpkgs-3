From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt4: enable gtk2 by default
Date: Thu, 13 Apr 2017 15:03:50 +0000
Message-ID: <24861.c293921764@nixpkgs.nixlore.dev>
In-Reply-To: <24861@nixpkgs.nixlore.dev>
References: <24861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24861#issuecomment-293921764
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Indeed, we don't need any wrapping. My point was that Qt 5 currently depends on GTK 3 for theming (sad but necessary), so we may as well have Qt 4 depend on GTK 2. I don't think there is any other way to make this work D:
