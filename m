From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscrabble: init at unstable-2019-03-11
Date: Wed, 22 May 2019 14:17:39 +0000
Message-ID: <44505.c494822639@nixpkgs.nixlore.dev>
In-Reply-To: <44505@nixpkgs.nixlore.dev>
References: <44505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44505#issuecomment-494822639
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Started hitting the same issue as @jtojnar when trying to open a PDF with Zathura, which used to work just before the last channel update about 2 weeks ago.

```
/nix/store/cvzabqj2wiymkkrdw0l0mk6pw9rkdx4v-gvfs-1.40.1/lib/gio/modules/libgioremote-volume-monitor.so: undefined symbol: g_mount_operation_get_is_tcrypt_system_volume
Failed to load module: /nix/store/cvzabqj2wiymkkrdw0l0mk6pw9rkdx4v-gvfs-1.40.1/lib/gio/modules/libgioremote-volume-monitor.so
```
