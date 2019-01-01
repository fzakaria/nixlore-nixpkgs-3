From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nixos cpufreq max min options
Date: Tue, 01 Jan 2019 10:18:56 +0000
Message-ID: <53041.rc244633079@nixpkgs.nixlore.dev>
In-Reply-To: <53041.rc244630923@nixpkgs.nixlore.dev>
References: <53041@nixpkgs.nixlore.dev> <53041.rc244630923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53041#discussion_r244633079
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -408,6 +408,15 @@
> [...]
>       </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +       The <option>powerManagement.cpuFreqGovernor</option> option has been
> +       aliased to <option>powerManagement.cpufreq.governor</option>.  On laptops,
> +       <option>powerManagement.cpuFreqGovernor</option> is sometimes set in
> +       <literal>/etc/nixos/hardware.nix</literal>, so you can rename it to the new

Sorry, I thought I had fixed that in a previous rebase.

Fixed in commit b0f10d2d531.
