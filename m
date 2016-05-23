From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-locatedb.service cannot create /var/cache
Date: Mon, 23 May 2016 12:16:53 +0000
Message-ID: <14132.c220964055@nixpkgs.nixlore.dev>
In-Reply-To: <14132@nixpkgs.nixlore.dev>
References: <14132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14132#issuecomment-220964055
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue was about the `update-locatedb.service` systemd service failing with a `Broken pipe` / `write error`, it wasn't about `locate` not being able to find the `locatedb` file, even after running `updatedb` manually (I would file a separate issue for that).

@madjestic is the error you are still getting the `Broken pipe` failure in the systemd service? If so, which release / branch / channel are you running?
