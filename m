From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom black video on NixOS
Date: Mon, 17 Dec 2018 19:23:15 +0000
Message-ID: <41203.c447966616@nixpkgs.nixlore.dev>
In-Reply-To: <41203@nixpkgs.nixlore.dev>
References: <41203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41203#issuecomment-447966616
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this issue with `zoom-us` from `18.09` as well as from `unstable`, and with kernel `4.14.88` as well as `4.19.9`.

When using Zoom, the video is blank (black) in the settings pane as well as any call, started by myself or anyone else, and waiting does not appear to make any difference. Other applications have no problem accessing the webcam (eg. `cheese`, `chromium`, etc.)

Edit: it *does* work when I roll back to back when I was on `18.03` and had `zoom-us` installed from `18.03` (`zoom-us` version `2.0.106600.0904`), using kernel `4.14.87`. However, trying to use `zoom-us` from `18.03` when I've actually got `18.09` installed results in an error to do with not being able to access some `.so`
