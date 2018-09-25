From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.5.1 -> 6.5.2
Date: Tue, 25 Sep 2018 14:28:39 +0000
Message-ID: <47322.c424365997@nixpkgs.nixlore.dev>
In-Reply-To: <47322@nixpkgs.nixlore.dev>
References: <47322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47322#issuecomment-424365997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47322&attempt_id=d08e524c-5919-40fb-ad6d-11b27182ff88)

Attempted: ace

Partial log (click to expand)
```
shrinking /nix/store/3hc18yjvwvcd85dvfc4k3gij7b51ggj0-ace-6.5.2/lib/libACEXML_XML_Svc_Conf_Parser.so.6.5.2
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3hc18yjvwvcd85dvfc4k3gij7b51ggj0-ace-6.5.2/lib  /nix/store/3hc18yjvwvcd85dvfc4k3gij7b51ggj0-ace-6.5.2/bin
patching script interpreter paths in /nix/store/3hc18yjvwvcd85dvfc4k3gij7b51ggj0-ace-6.5.2
/nix/store/3hc18yjvwvcd85dvfc4k3gij7b51ggj0-ace-6.5.2/share/ace/bin/mwc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/kdbzhdzm43r58smfx29x3233dagihxp5-perl-5.28.0/bin/perl"
/nix/store/3hc18yjvwvcd85dvfc4k3gij7b51ggj0-ace-6.5.2/share/ace/bin/add_rel_link.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/3hc18yjvwvcd85dvfc4k3gij7b51ggj0-ace-6.5.2/share/ace/bin/depgen.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/kdbzhdzm43r58smfx29x3233dagihxp5-perl-5.28.0/bin/perl"
/nix/store/3hc18yjvwvcd85dvfc4k3gij7b51ggj0-ace-6.5.2/share/ace/bin/mpc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/kdbzhdzm43r58smfx29x3233dagihxp5-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/3hc18yjvwvcd85dvfc4k3gij7b51ggj0-ace-6.5.2...
/nix/store/3hc18yjvwvcd85dvfc4k3gij7b51ggj0-ace-6.5.2
```
