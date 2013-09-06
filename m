From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Storm
Date: Fri, 06 Sep 2013 08:17:46 +0000
Message-ID: <901.c23925524@nixpkgs.nixlore.dev>
In-Reply-To: <901@nixpkgs.nixlore.dev>
References: <901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/901#issuecomment-23925524
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jzmq from c5750ea3e9b5bb0f746f3a78d9d4ebdeb26f28ef fails to build on linux:
building zmq.jar
javac -d . org/zeromq/ZMQ.java org/zeromq/ZMQException.java org/zeromq/ZMQQueue.java org/zeromq/ZMQForwarder.java org/zeromq/ZMQStreamer.java org/zeromq/ZContext.java org/zeromq/ZFrame.java org/zeromq/ZMsg.java org/zeromq/ZThread.java org/zeromq/EmbeddedLibraryTools.java
org/zeromq/ZMQ.java:210: error: unmappable character for encoding ASCII
     \* Starts the built-in ??MQ proxy in the current application thread.
                           ^
org/zeromq/ZMQ.java:210: error: unmappable character for encoding ASCII
     \* Starts the built-in ??MQ proxy in the current application thread.
