From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymapp: 1.3.7 -> 2.2.3
Date: Sun, 27 Dec 2026 23:37:14 +0000
Message-ID: <606232.c8133353426@nixpkgs.nixlore.dev>
In-Reply-To: <606232@nixpkgs.nixlore.dev>
References: <606232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606232#issuecomment-8133353426
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227233714.BuxcnJrY879hSWdfYIfNPEdy-O5g52JlBNe0AyWwfc4@z>

linux part look mostly good to me.

Only thing that i notice is that the app icons for the smart layer do not work.

The logs show errors like

```
1798414499972 ERROR tauri::protocol::asset: asset protocol not configured to allow the path: /run/current-system/sw/share/icons/hicolor/scalable/apps/spectacle.svg
1798414499972 ERROR tauri::protocol::asset: asset protocol not configured to allow the path: /run/current-system/sw/share/icons/hicolor/256x256/apps/steam.png
1798414499972 ERROR tauri::protocol::asset: asset protocol not configured to allow the path: /run/current-system/sw/share/icons/hicolor/64x64/apps/teamspeak6-client.png
1798414499981 ERROR tauri::protocol::asset: asset protocol not configured to allow the path: /etc/profiles/per-user/shawn/share/pixmaps/vscode.png

```

but not sure if that is a thing that we can fix.


@afh  could you possibly check the darwin part, as you added it back the days for v1?
