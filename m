From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ZFS: Adding ZED configuration options
Date: Fri, 09 Aug 2019 02:39:12 +0000
Message-ID: <64306.rc312311536@nixpkgs.nixlore.dev>
In-Reply-To: <64306.rc304011062@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev> <64306.rc304011062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306#discussion_r312311536
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -90,6 +91,202 @@ let
> [...]
> +      # If ZED_SYSLOG_SUBCLASS_INCLUDE is set, only subclasses
> +      # matching the pattern are logged. Use the pipe symbol (|)
> +      # or shell wildcards (*, ?) to match multiple subclasses.
> +      # Otherwise, if ZED_SYSLOG_SUBCLASS_EXCLUDE is set, the
> +      # matching subclasses are excluded from logging.
> +      #ZED_SYSLOG_SUBCLASS_INCLUDE="checksum|scrub_*|vdev.*"
> +      #ZED_SYSLOG_SUBCLASS_EXCLUDE="statechange|config_*|history_event"
> +    ''

This isn't resolved
