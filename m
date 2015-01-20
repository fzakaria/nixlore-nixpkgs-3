From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: wrap gst-{launch,inspect,typefind} with GST_PLUGIN_SYSTEM_PATH
Date: Tue, 20 Jan 2015 20:53:46 +0000
Message-ID: <5878.c70731019@nixpkgs.nixlore.dev>
In-Reply-To: <5878@nixpkgs.nixlore.dev>
References: <5878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5878#issuecomment-70731019
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed. (Reminder to self: don't do last minute clean-ups!)

@vcunat, I remember you've talked about implementing a better way to handle "plugin-like" packages in nixpkgs. What's the status of that?

This PR is one way to do it, just looping over $NIX_PROFILES. Implementation wise, it's not optimal (having to wrap individual binaries...), but functionality-wise I like it a lot :-)
