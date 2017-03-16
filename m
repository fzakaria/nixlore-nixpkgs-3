From: "VictorJava" <VictorJava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: 2.6.8 -> 2.6.10
Date: Thu, 16 Mar 2017 13:19:45 +0000
Message-ID: <23902.c287054121@nixpkgs.nixlore.dev>
In-Reply-To: <23902@nixpkgs.nixlore.dev>
References: <23902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23902#issuecomment-287054121
X-GitHub-Login: VictorJava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get this error

    so, command are being executed:
    gem install --install-dir /home/rmrake/ rake
    gem -v
    ruby -v
    echo "GEM_HOME:"
    echo $GEM_HOME
    echo "------"
    bundle install  --path ~/.bundler/vendor/bundle
    bundle exec fastlane install_plugins

Whole stacktrace including ruby and gem version check:
https://gist.github.com/VictorJava/3164efdc4cf941db94185cea0e86b7e9
(Script is executed by Jenkins slave with ubuntu 16.04).
