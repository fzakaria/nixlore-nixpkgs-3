From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Help fix quodlibet! (Doesn't find icons)
Date: Fri, 10 May 2019 01:41:06 +0000
Message-ID: <61219.c491123809@nixpkgs.nixlore.dev>
In-Reply-To: <61219@nixpkgs.nixlore.dev>
References: <61219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61219#issuecomment-491123809
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hicolor-icon-theme does not really contain any icons, users are expected to choose an icon theme and install it globally (though some prefer to include Adwaita to make the icons work even for users without icon theme, see discussion on https://github.com/NixOS/nixpkgs/pull/43150.)

Not really sure why tray icon tests are failing and will not be able to debug anytime soon. Maybe @lazka will have some idea.
