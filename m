From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sun, 20 Dec 2026 12:10:31 +0000
Message-ID: <520196.rc4992878032@nixpkgs.nixlore.dev>
In-Reply-To: <520196.rc4992768972@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.rc4992768972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4992878032
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +    # therefore they're added ass passthru tests
> +    disabledTests = [ ];
> +    enabledTests = [
> +      "bridge_keeps_serving_past_a_pipe_buffer_of_access_log"
> +      "start_works_when_log_dir_cannot_be_created"
> +      "bridge_streams_what_it_can_with_the_loaded_definitions"
> +    ];
> +  };

I think, I've found a good solution. :)
