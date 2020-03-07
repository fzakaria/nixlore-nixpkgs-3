From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Sat, 07 Mar 2020 11:20:14 +0000
Message-ID: <80447.rc389247620@nixpkgs.nixlore.dev>
In-Reply-To: <80447.patch.849e16888f43@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.patch.849e16888f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r389247620
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -712,6 +712,25 @@ auth required pam_succeed_if.so uid >= 1000 quiet
>       For further reference, please read <link xlink:href="https://github.com/NixOS/nixpkgs/pull/68953">#68953</link> or the corresponding <link xlink:href="https://discourse.nixos.org/t/predictable-network-interface-names-in-initrd/4055">discourse thread</link>.
>      </para>
>     </listitem>
> +   <!-- TODO re-add changelog

Note to self: as soon as we have enough approvals here I should update the release notes.
