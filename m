From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ino` can't find boards.txt
Date: Thu, 01 Jun 2017 14:02:08 +0000
Message-ID: <26274.c305502424@nixpkgs.nixlore.dev>
In-Reply-To: <26274@nixpkgs.nixlore.dev>
References: <26274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26274#issuecomment-305502424
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arduino 1.8 is in master as of yesterday, see [#26294](https://github.com/NixOS/nixpkgs/pull/26294). I followed the [link](https://github.com/amperka/ino) to the `ino` sources and there haven't been any updates there for three years, which is why it doesn't work with recent versions of Arduino. `ino` should probably be removed from Nixpkgs. If you're wanting to build for your Arduino from the command line, try this instead: [There is no "Arduino" language](http://hackaday.com/2015/07/28/embed-with-elliot-there-is-no-arduino-language/).
