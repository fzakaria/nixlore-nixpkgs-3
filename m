From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_gnome-photos:_3.32.0_=E2=86=92_3.32.1?=
Date: Fri, 23 Aug 2019 17:38:24 +0000
Message-ID: <67318.c524400824@nixpkgs.nixlore.dev>
In-Reply-To: <67318@nixpkgs.nixlore.dev>
References: <67318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67318#issuecomment-524400824
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see warnings in the test for tracker dbus interfaces
```
machine# [   20.071667] .gnome-photos-w[903]: Unable to create PhotosTrackerQueue: Failed to load SPARQL backend: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Tracker1 was not provided by any .service files
machine# [   20.131247] .gnome-photos-w[903]: Unable to create PhotosTrackerQueue: Failed to load SPARQL backend: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Tracker1 was not provided by any .service files
```

Think we should enable them?
