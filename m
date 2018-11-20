From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Mindforger-1.48
Date: Tue, 20 Nov 2018 18:54:37 +0000
Message-ID: <50851.rc235127842@nixpkgs.nixlore.dev>
In-Reply-To: <50851.patch.6aacd9c08e46@nixpkgs.nixlore.dev>
References: <50851@nixpkgs.nixlore.dev> <50851.patch.6aacd9c08e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50851#discussion_r235127842
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mindforger/default.nix b/pkgs/applications/editors/mindforger/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Thinking Notebook & Markdown IDE";
> +    longDescription = ''
> +     MindForger is actually more than an editor or IDE - it's human
> +     mind inspired personal knowledge management tool
> +    '';
> +    homepage = https://www.mindforger.com;
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Plus;
```
because source files headers states:
> under the terms of the GNU General Public License
 as published by the Free Software Foundation; either version 2
 of the License, or (at your option) any later version.
