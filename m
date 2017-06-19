From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnash: init at 0.8.11-2017-03-08 [WIP]
Date: Mon, 19 Jun 2017 13:16:21 +0000
Message-ID: <26620.c309436235@nixpkgs.nixlore.dev>
In-Reply-To: <26620@nixpkgs.nixlore.dev>
References: <26620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26620#issuecomment-309436235
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mp3 decoder is in gst-plugins-ugly but gnash doesn't seem to pick it up:
```
[3868:1] 23499 ERROR: Could not start event sound: MediaHandlerGst::createAudioDecoder: Couldn't find a plugin for audio type audio/mpeg! -- MediaHandler::createFlashAudioDecoder: no available flash decoders for codec 2 (MP3)
[3868:1] 23581 ERROR: Missing plugin, but plugin installing not supported. Will try anyway, but expect failure.
[3868:1] 23581 ERROR: gst_install_plugins_async failed. Please report.
```
