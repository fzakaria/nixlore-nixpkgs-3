From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.tracker-miners: GStreamer extractor doesn't work
Date: Fri, 24 Sep 2021 00:58:58 +0000
Message-ID: <39545.c926267495@nixpkgs.nixlore.dev>
In-Reply-To: <39545@nixpkgs.nixlore.dev>
References: <39545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39545#issuecomment-926267495
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe also `systemctl --user daemon-reload` to make sure the right service is used?
