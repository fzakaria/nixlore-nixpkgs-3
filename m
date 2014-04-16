From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Transmission-gtk fail
Date: Wed, 16 Apr 2014 18:25:12 +0000
Message-ID: <2295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2295
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to open "open dialog" to choose file and `transmission-gtk` falls with
`(.transmission-gtk-wrapped:6677): GLib-GIO-CRITICAL **: g_settings_schema_source_lookup: assertion 'source != NULL' failed`

`(.transmission-gtk-wrapped:6677): GLib-GIO-ERROR **: No GSettings schemas are installed on the system`
`[1]    6677 trace trap  transmission-gtk`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2295
