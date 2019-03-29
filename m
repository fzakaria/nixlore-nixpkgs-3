From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscrabble: init at unstable-2019-03-11
Date: Fri, 29 Mar 2019 11:21:16 +0000
Message-ID: <44505.c477963015@nixpkgs.nixlore.dev>
In-Reply-To: <44505@nixpkgs.nixlore.dev>
References: <44505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44505#issuecomment-477963015
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I am getting

```
/nix/store/sck8x99a3lsjlxwns4sgy1zaf8ll31hc-gvfs-1.38.1/lib/gio/modules/libgioremote-volume-monitor.so: undefined symbol: g_mount_operation_get_is_tcrypt_system_volume
Failed to load module: /nix/store/sck8x99a3lsjlxwns4sgy1zaf8ll31hc-gvfs-1.38.1/lib/gio/modules/libgioremote-volume-monitor.so

** (gst-plugin-scanner:9640): CRITICAL **: 12:18:04.914: pygobject initialization failed
```
