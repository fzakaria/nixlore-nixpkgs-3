From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-launch-1.0 needs glib-networking for SSL/TLS support
Date: Thu, 22 Oct 2020 08:39:24 +0000
Message-ID: <72579.c714331837@nixpkgs.nixlore.dev>
In-Reply-To: <72579@nixpkgs.nixlore.dev>
References: <72579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72579#issuecomment-714331837
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A call to g_io_modules_scan_all_in_directory somewhere should allow to dynamically load glib-networking.
